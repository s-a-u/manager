require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @task = tasks(:one)
  end

  test "should get index" do
    get tasks_url
    assert_response :success
  end

  test "should get new" do
    get new_task_url
    assert_response :success
  end

  test "should create task" do
    assert_difference("Task.count") do
      post tasks_url, params: { task: { description: @task.description, done: @task.done, project_id: @task.project_id, title: @task.title } }
    end

    assert_redirected_to task_url(Task.last)
  end

  test "should not create task without title" do
    assert_no_difference("Task.count") do
      post tasks_url, params: { task: { title: "", project_id: @task.project_id } }
    end

    assert_response :unprocessable_content
  end

  test "should prefill project on new" do
    get new_task_url(project_id: @task.project_id)
    assert_select "select#task_project_id option[selected][value=?]", @task.project_id.to_s
  end

  test "should show task" do
    get task_url(@task)
    assert_response :success
  end

  test "should get edit" do
    get edit_task_url(@task)
    assert_response :success
  end

  test "should update task" do
    patch task_url(@task), params: { task: { description: @task.description, done: @task.done, project_id: @task.project_id, title: @task.title } }
    assert_redirected_to task_url(@task)
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do
      delete task_url(@task)
    end

    assert_redirected_to project_url(@task.project)
  end
end
